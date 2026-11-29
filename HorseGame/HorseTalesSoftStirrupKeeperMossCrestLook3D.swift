import SceneKit
import UIKit

/// Soft HT SoftStirrupKeeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupKeeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXJBlooms(on: root)
        addHXJStems(on: root)
        addHXJLeaves(on: root)
        addHXJBees(on: root)
        addHXJDew(on: root)
        addHXJGrass(on: root)
        addHXJButterfly(on: root)
        addHXJStone(on: root)
        addHXJSoil(on: root)
        addHXJCloth(on: root)
        addHXJBase(on: root)
        addHXJShadow(on: root)
        polishSoftStirrupKeeperMossCrestMaterials(on: root)
    }

    private static func addHXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupKeeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXJStems(on root: SCNNode) {
        if root.childNode(withName: "htHXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupKeeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupKeeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXJBees(on root: SCNNode) {
        if root.childNode(withName: "htHXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupKeeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXJDew(on root: SCNNode) {
        if root.childNode(withName: "htHXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupKeeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupKeeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupKeeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXJStone(on root: SCNNode) {
        if root.childNode(withName: "htHXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupKeeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupKeeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupKeeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXJBase(on root: SCNNode) {
        if root.childNode(withName: "htHXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupKeeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStirrupKeeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupKeeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
