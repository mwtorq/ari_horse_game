import SceneKit
import UIKit

/// Soft HT SoftWreathGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEZBlooms(on: root)
        addJEZStems(on: root)
        addJEZLeaves(on: root)
        addJEZBees(on: root)
        addJEZDew(on: root)
        addJEZGrass(on: root)
        addJEZButterfly(on: root)
        addJEZStone(on: root)
        addJEZSoil(on: root)
        addJEZCloth(on: root)
        addJEZBase(on: root)
        addJEZShadow(on: root)
        polishSoftWreathGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJEZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEZStems(on root: SCNNode) {
        if root.childNode(withName: "htJEZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEZBees(on root: SCNNode) {
        if root.childNode(withName: "htJEZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEZDew(on root: SCNNode) {
        if root.childNode(withName: "htJEZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEZStone(on root: SCNNode) {
        if root.childNode(withName: "htJEZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEZBase(on root: SCNNode) {
        if root.childNode(withName: "htJEZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWreathGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
