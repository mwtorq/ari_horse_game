import SceneKit
import UIKit

/// Soft HT SoftFennelCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFennelCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFeoBlooms(on: root)
        addFeoStems(on: root)
        addFeoLeaves(on: root)
        addFeoBees(on: root)
        addFeoDew(on: root)
        addFeoGrass(on: root)
        addFeoButterfly(on: root)
        addFeoStone(on: root)
        addFeoSoil(on: root)
        addFeoCloth(on: root)
        addFeoBase(on: root)
        addFeoShadow(on: root)
        polishSoftFennelCrestMaterials(on: root)
    }

    private static func addFeoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFeoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFennelCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeoStems(on root: SCNNode) {
        if root.childNode(withName: "htFeoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFennelCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFeoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFeoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFennelCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFeoBees(on root: SCNNode) {
        if root.childNode(withName: "htFeoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFennelCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeoDew(on root: SCNNode) {
        if root.childNode(withName: "htFeoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFennelCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFeoGrass(on root: SCNNode) {
        if root.childNode(withName: "htFeoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFennelCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFeoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFeoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFennelCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFeoStone(on root: SCNNode) {
        if root.childNode(withName: "htFeoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFennelCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFeoSoil(on root: SCNNode) {
        if root.childNode(withName: "htFeoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFennelCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeoCloth(on root: SCNNode) {
        if root.childNode(withName: "htFeoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFennelCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeoBase(on root: SCNNode) {
        if root.childNode(withName: "htFeoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFennelCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFeoShadow(on root: SCNNode) {
        if root.childNode(withName: "htFeoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFeoShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFennelCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFennelCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
