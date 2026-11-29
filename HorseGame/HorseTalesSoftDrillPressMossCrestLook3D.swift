import SceneKit
import UIKit

/// Soft HT SoftDrillPressMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrillPressMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVABlooms(on: root)
        addCVAStems(on: root)
        addCVALeaves(on: root)
        addCVABees(on: root)
        addCVADew(on: root)
        addCVAGrass(on: root)
        addCVAButterfly(on: root)
        addCVAStone(on: root)
        addCVASoil(on: root)
        addCVACloth(on: root)
        addCVABase(on: root)
        addCVAShadow(on: root)
        polishSoftDrillPressMossCrestMaterials(on: root)
    }

    private static func addCVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrillPressMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVAStems(on root: SCNNode) {
        if root.childNode(withName: "htCVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrillPressMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrillPressMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVABees(on root: SCNNode) {
        if root.childNode(withName: "htCVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrillPressMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVADew(on root: SCNNode) {
        if root.childNode(withName: "htCVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrillPressMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrillPressMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrillPressMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVAStone(on root: SCNNode) {
        if root.childNode(withName: "htCVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrillPressMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVASoil(on root: SCNNode) {
        if root.childNode(withName: "htCVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrillPressMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVACloth(on root: SCNNode) {
        if root.childNode(withName: "htCVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrillPressMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVABase(on root: SCNNode) {
        if root.childNode(withName: "htCVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrillPressMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDrillPressMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrillPressMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
