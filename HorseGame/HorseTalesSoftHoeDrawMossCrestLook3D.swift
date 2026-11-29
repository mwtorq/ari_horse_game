import SceneKit
import UIKit

/// Soft HT SoftHoeDrawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoeDrawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMFBlooms(on: root)
        addDMFStems(on: root)
        addDMFLeaves(on: root)
        addDMFBees(on: root)
        addDMFDew(on: root)
        addDMFGrass(on: root)
        addDMFButterfly(on: root)
        addDMFStone(on: root)
        addDMFSoil(on: root)
        addDMFCloth(on: root)
        addDMFBase(on: root)
        addDMFShadow(on: root)
        polishSoftHoeDrawMossCrestMaterials(on: root)
    }

    private static func addDMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoeDrawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMFStems(on root: SCNNode) {
        if root.childNode(withName: "htDMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoeDrawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoeDrawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMFBees(on root: SCNNode) {
        if root.childNode(withName: "htDMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoeDrawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMFDew(on root: SCNNode) {
        if root.childNode(withName: "htDMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoeDrawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoeDrawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoeDrawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMFStone(on root: SCNNode) {
        if root.childNode(withName: "htDMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoeDrawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoeDrawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoeDrawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMFBase(on root: SCNNode) {
        if root.childNode(withName: "htDMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoeDrawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoeDrawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoeDrawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
