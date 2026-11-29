import SceneKit
import UIKit

/// Soft HT SoftBlueCohoshCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlueCohoshCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBldBlooms(on: root)
        addBldStems(on: root)
        addBldLeaves(on: root)
        addBldBees(on: root)
        addBldDew(on: root)
        addBldGrass(on: root)
        addBldButterfly(on: root)
        addBldStone(on: root)
        addBldSoil(on: root)
        addBldCloth(on: root)
        addBldBase(on: root)
        addBldShadow(on: root)
        polishSoftBlueCohoshCrestMaterials(on: root)
    }

    private static func addBldBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBldBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlueCohoshCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBldStems(on root: SCNNode) {
        if root.childNode(withName: "htBldStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlueCohoshCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBldLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBldLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlueCohoshCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBldBees(on root: SCNNode) {
        if root.childNode(withName: "htBldBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlueCohoshCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBldDew(on root: SCNNode) {
        if root.childNode(withName: "htBldDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlueCohoshCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBldGrass(on root: SCNNode) {
        if root.childNode(withName: "htBldGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlueCohoshCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBldButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBldButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlueCohoshCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBldStone(on root: SCNNode) {
        if root.childNode(withName: "htBldStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlueCohoshCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBldSoil(on root: SCNNode) {
        if root.childNode(withName: "htBldSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueCohoshCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBldCloth(on root: SCNNode) {
        if root.childNode(withName: "htBldCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueCohoshCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBldBase(on root: SCNNode) {
        if root.childNode(withName: "htBldBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueCohoshCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBldShadow(on root: SCNNode) {
        if root.childNode(withName: "htBldShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBldShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlueCohoshCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlueCohoshCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
