import SceneKit
import UIKit

/// Soft HT SoftHorseradishRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorseradishRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJFBlooms(on: root)
        addAJFStems(on: root)
        addAJFLeaves(on: root)
        addAJFBees(on: root)
        addAJFDew(on: root)
        addAJFGrass(on: root)
        addAJFButterfly(on: root)
        addAJFStone(on: root)
        addAJFSoil(on: root)
        addAJFCloth(on: root)
        addAJFBase(on: root)
        addAJFShadow(on: root)
        polishSoftHorseradishRowMossCrestMaterials(on: root)
    }

    private static func addAJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorseradishRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJFStems(on root: SCNNode) {
        if root.childNode(withName: "htAJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorseradishRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorseradishRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJFBees(on root: SCNNode) {
        if root.childNode(withName: "htAJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorseradishRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJFDew(on root: SCNNode) {
        if root.childNode(withName: "htAJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorseradishRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorseradishRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorseradishRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJFStone(on root: SCNNode) {
        if root.childNode(withName: "htAJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorseradishRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHorseradishRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHorseradishRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJFBase(on root: SCNNode) {
        if root.childNode(withName: "htAJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHorseradishRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHorseradishRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorseradishRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
