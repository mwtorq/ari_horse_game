import SceneKit
import UIKit

/// Soft HT SoftJoePyeWeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeWeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJwcBlooms(on: root)
        addJwcStems(on: root)
        addJwcLeaves(on: root)
        addJwcBees(on: root)
        addJwcDew(on: root)
        addJwcGrass(on: root)
        addJwcButterfly(on: root)
        addJwcStone(on: root)
        addJwcSoil(on: root)
        addJwcCloth(on: root)
        addJwcBase(on: root)
        addJwcShadow(on: root)
        polishSoftJoePyeWeedCrestMaterials(on: root)
    }

    private static func addJwcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJwcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeWeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwcStems(on root: SCNNode) {
        if root.childNode(withName: "htJwcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeWeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJwcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeWeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJwcBees(on root: SCNNode) {
        if root.childNode(withName: "htJwcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeWeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwcDew(on root: SCNNode) {
        if root.childNode(withName: "htJwcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeWeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJwcGrass(on root: SCNNode) {
        if root.childNode(withName: "htJwcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeWeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJwcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJwcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeWeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJwcStone(on root: SCNNode) {
        if root.childNode(withName: "htJwcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeWeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJwcSoil(on root: SCNNode) {
        if root.childNode(withName: "htJwcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJoePyeWeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwcCloth(on root: SCNNode) {
        if root.childNode(withName: "htJwcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJoePyeWeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwcBase(on root: SCNNode) {
        if root.childNode(withName: "htJwcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJoePyeWeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJwcShadow(on root: SCNNode) {
        if root.childNode(withName: "htJwcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJwcShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softJoePyeWeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeWeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
