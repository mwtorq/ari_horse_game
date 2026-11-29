import SceneKit
import UIKit

/// Soft HT SoftSingleHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSingleHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYOBlooms(on: root)
        addBYOStems(on: root)
        addBYOLeaves(on: root)
        addBYOBees(on: root)
        addBYODew(on: root)
        addBYOGrass(on: root)
        addBYOButterfly(on: root)
        addBYOStone(on: root)
        addBYOSoil(on: root)
        addBYOCloth(on: root)
        addBYOBase(on: root)
        addBYOShadow(on: root)
        polishSoftSingleHarnessMossCrestMaterials(on: root)
    }

    private static func addBYOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSingleHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYOStems(on root: SCNNode) {
        if root.childNode(withName: "htBYOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSingleHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSingleHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYOBees(on root: SCNNode) {
        if root.childNode(withName: "htBYOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSingleHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYODew(on root: SCNNode) {
        if root.childNode(withName: "htBYODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYODew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSingleHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSingleHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSingleHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYOStone(on root: SCNNode) {
        if root.childNode(withName: "htBYOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSingleHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingleHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingleHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYOBase(on root: SCNNode) {
        if root.childNode(withName: "htBYOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingleHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYOShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSingleHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSingleHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
