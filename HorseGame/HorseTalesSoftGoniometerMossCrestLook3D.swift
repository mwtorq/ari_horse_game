import SceneKit
import UIKit

/// Soft HT SoftGoniometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGoniometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMJBlooms(on: root)
        addCMJStems(on: root)
        addCMJLeaves(on: root)
        addCMJBees(on: root)
        addCMJDew(on: root)
        addCMJGrass(on: root)
        addCMJButterfly(on: root)
        addCMJStone(on: root)
        addCMJSoil(on: root)
        addCMJCloth(on: root)
        addCMJBase(on: root)
        addCMJShadow(on: root)
        polishSoftGoniometerMossCrestMaterials(on: root)
    }

    private static func addCMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softGoniometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMJStems(on root: SCNNode) {
        if root.childNode(withName: "htCMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softGoniometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softGoniometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMJBees(on root: SCNNode) {
        if root.childNode(withName: "htCMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softGoniometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMJDew(on root: SCNNode) {
        if root.childNode(withName: "htCMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softGoniometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softGoniometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softGoniometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMJStone(on root: SCNNode) {
        if root.childNode(withName: "htCMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softGoniometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoniometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoniometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMJBase(on root: SCNNode) {
        if root.childNode(withName: "htCMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoniometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softGoniometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGoniometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
