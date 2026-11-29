import SceneKit
import UIKit

/// Soft HT SoftZipTieCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftZipTieCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWJBlooms(on: root)
        addFWJStems(on: root)
        addFWJLeaves(on: root)
        addFWJBees(on: root)
        addFWJDew(on: root)
        addFWJGrass(on: root)
        addFWJButterfly(on: root)
        addFWJStone(on: root)
        addFWJSoil(on: root)
        addFWJCloth(on: root)
        addFWJBase(on: root)
        addFWJShadow(on: root)
        polishSoftZipTieCampMossCrestMaterials(on: root)
    }

    private static func addFWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softZipTieCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWJStems(on root: SCNNode) {
        if root.childNode(withName: "htFWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softZipTieCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softZipTieCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWJBees(on root: SCNNode) {
        if root.childNode(withName: "htFWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softZipTieCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWJDew(on root: SCNNode) {
        if root.childNode(withName: "htFWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softZipTieCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softZipTieCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softZipTieCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWJStone(on root: SCNNode) {
        if root.childNode(withName: "htFWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softZipTieCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softZipTieCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softZipTieCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWJBase(on root: SCNNode) {
        if root.childNode(withName: "htFWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softZipTieCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softZipTieCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftZipTieCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
