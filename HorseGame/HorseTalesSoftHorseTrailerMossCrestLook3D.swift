import SceneKit
import UIKit

/// Soft HT SoftHorseTrailerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseTrailerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZSBlooms(on: root)
        addAZSStems(on: root)
        addAZSLeaves(on: root)
        addAZSBees(on: root)
        addAZSDew(on: root)
        addAZSGrass(on: root)
        addAZSButterfly(on: root)
        addAZSStone(on: root)
        addAZSSoil(on: root)
        addAZSCloth(on: root)
        addAZSBase(on: root)
        addAZSShadow(on: root)
        polishSoftHorseTrailerMossCrestMaterials(on: root)
    }

    private static func addAZSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseTrailerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZSStems(on root: SCNNode) {
        if root.childNode(withName: "htAZSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseTrailerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseTrailerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZSBees(on root: SCNNode) {
        if root.childNode(withName: "htAZSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseTrailerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZSDew(on root: SCNNode) {
        if root.childNode(withName: "htAZSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseTrailerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZSGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseTrailerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseTrailerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZSStone(on root: SCNNode) {
        if root.childNode(withName: "htAZSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseTrailerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZSSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseTrailerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZSCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseTrailerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZSBase(on root: SCNNode) {
        if root.childNode(withName: "htAZSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseTrailerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZSShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHorseTrailerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseTrailerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
