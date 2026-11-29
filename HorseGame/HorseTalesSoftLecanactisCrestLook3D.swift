import SceneKit
import UIKit

/// Soft HT SoftLecanactisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLecanactisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLmiBlooms(on: root)
        addLmiStems(on: root)
        addLmiLeaves(on: root)
        addLmiBees(on: root)
        addLmiDew(on: root)
        addLmiGrass(on: root)
        addLmiButterfly(on: root)
        addLmiStone(on: root)
        addLmiSoil(on: root)
        addLmiCloth(on: root)
        addLmiBase(on: root)
        addLmiShadow(on: root)
        polishSoftLecanactisCrestMaterials(on: root)
    }

    private static func addLmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLecanactisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmiStems(on root: SCNNode) {
        if root.childNode(withName: "htLmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLecanactisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLecanactisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmiBees(on root: SCNNode) {
        if root.childNode(withName: "htLmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLecanactisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmiDew(on root: SCNNode) {
        if root.childNode(withName: "htLmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLecanactisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLecanactisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLecanactisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmiStone(on root: SCNNode) {
        if root.childNode(withName: "htLmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLecanactisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecanactisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecanactisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmiBase(on root: SCNNode) {
        if root.childNode(withName: "htLmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecanactisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLecanactisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLecanactisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
