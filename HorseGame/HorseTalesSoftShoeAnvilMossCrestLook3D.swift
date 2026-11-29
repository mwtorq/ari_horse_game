import SceneKit
import UIKit

/// Soft HT SoftShoeAnvilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShoeAnvilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFABlooms(on: root)
        addCFAStems(on: root)
        addCFALeaves(on: root)
        addCFABees(on: root)
        addCFADew(on: root)
        addCFAGrass(on: root)
        addCFAButterfly(on: root)
        addCFAStone(on: root)
        addCFASoil(on: root)
        addCFACloth(on: root)
        addCFABase(on: root)
        addCFAShadow(on: root)
        polishSoftShoeAnvilMossCrestMaterials(on: root)
    }

    private static func addCFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShoeAnvilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFAStems(on root: SCNNode) {
        if root.childNode(withName: "htCFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShoeAnvilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShoeAnvilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFABees(on root: SCNNode) {
        if root.childNode(withName: "htCFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShoeAnvilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFADew(on root: SCNNode) {
        if root.childNode(withName: "htCFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShoeAnvilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShoeAnvilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShoeAnvilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFAStone(on root: SCNNode) {
        if root.childNode(withName: "htCFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShoeAnvilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFASoil(on root: SCNNode) {
        if root.childNode(withName: "htCFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoeAnvilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFACloth(on root: SCNNode) {
        if root.childNode(withName: "htCFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoeAnvilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFABase(on root: SCNNode) {
        if root.childNode(withName: "htCFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoeAnvilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShoeAnvilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShoeAnvilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
