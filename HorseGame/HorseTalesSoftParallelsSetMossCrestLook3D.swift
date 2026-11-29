import SceneKit
import UIKit

/// Soft HT SoftParallelsSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParallelsSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGABlooms(on: root)
        addEGAStems(on: root)
        addEGALeaves(on: root)
        addEGABees(on: root)
        addEGADew(on: root)
        addEGAGrass(on: root)
        addEGAButterfly(on: root)
        addEGAStone(on: root)
        addEGASoil(on: root)
        addEGACloth(on: root)
        addEGABase(on: root)
        addEGAShadow(on: root)
        polishSoftParallelsSetMossCrestMaterials(on: root)
    }

    private static func addEGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softParallelsSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGAStems(on root: SCNNode) {
        if root.childNode(withName: "htEGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softParallelsSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softParallelsSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGABees(on root: SCNNode) {
        if root.childNode(withName: "htEGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softParallelsSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGADew(on root: SCNNode) {
        if root.childNode(withName: "htEGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softParallelsSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softParallelsSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softParallelsSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGAStone(on root: SCNNode) {
        if root.childNode(withName: "htEGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softParallelsSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGASoil(on root: SCNNode) {
        if root.childNode(withName: "htEGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelsSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGACloth(on root: SCNNode) {
        if root.childNode(withName: "htEGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelsSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGABase(on root: SCNNode) {
        if root.childNode(withName: "htEGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelsSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParallelsSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParallelsSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
