import SceneKit
import UIKit

/// Soft HT SoftWreathTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFZBlooms(on: root)
        addJFZStems(on: root)
        addJFZLeaves(on: root)
        addJFZBees(on: root)
        addJFZDew(on: root)
        addJFZGrass(on: root)
        addJFZButterfly(on: root)
        addJFZStone(on: root)
        addJFZSoil(on: root)
        addJFZCloth(on: root)
        addJFZBase(on: root)
        addJFZShadow(on: root)
        polishSoftWreathTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFZStems(on root: SCNNode) {
        if root.childNode(withName: "htJFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFZBees(on root: SCNNode) {
        if root.childNode(withName: "htJFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFZDew(on root: SCNNode) {
        if root.childNode(withName: "htJFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFZStone(on root: SCNNode) {
        if root.childNode(withName: "htJFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFZBase(on root: SCNNode) {
        if root.childNode(withName: "htJFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
