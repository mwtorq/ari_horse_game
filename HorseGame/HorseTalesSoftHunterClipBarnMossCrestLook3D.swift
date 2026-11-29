import SceneKit
import UIKit

/// Soft HT SoftHunterClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHunterClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSEBlooms(on: root)
        addFSEStems(on: root)
        addFSELeaves(on: root)
        addFSEBees(on: root)
        addFSEDew(on: root)
        addFSEGrass(on: root)
        addFSEButterfly(on: root)
        addFSEStone(on: root)
        addFSESoil(on: root)
        addFSECloth(on: root)
        addFSEBase(on: root)
        addFSEShadow(on: root)
        polishSoftHunterClipBarnMossCrestMaterials(on: root)
    }

    private static func addFSEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHunterClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSEStems(on root: SCNNode) {
        if root.childNode(withName: "htFSEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHunterClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSELeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHunterClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSEBees(on root: SCNNode) {
        if root.childNode(withName: "htFSEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHunterClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSEDew(on root: SCNNode) {
        if root.childNode(withName: "htFSEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHunterClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSEGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHunterClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHunterClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSEStone(on root: SCNNode) {
        if root.childNode(withName: "htFSEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHunterClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSESoil(on root: SCNNode) {
        if root.childNode(withName: "htFSESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHunterClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSECloth(on root: SCNNode) {
        if root.childNode(withName: "htFSECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHunterClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSEBase(on root: SCNNode) {
        if root.childNode(withName: "htFSEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHunterClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSEShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHunterClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHunterClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
