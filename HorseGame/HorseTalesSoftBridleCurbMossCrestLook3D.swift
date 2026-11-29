import SceneKit
import UIKit

/// Soft HT SoftBridleCurbMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleCurbMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOABlooms(on: root)
        addHOAStems(on: root)
        addHOALeaves(on: root)
        addHOABees(on: root)
        addHOADew(on: root)
        addHOAGrass(on: root)
        addHOAButterfly(on: root)
        addHOAStone(on: root)
        addHOASoil(on: root)
        addHOACloth(on: root)
        addHOABase(on: root)
        addHOAShadow(on: root)
        polishSoftBridleCurbMossCrestMaterials(on: root)
    }

    private static func addHOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleCurbMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOAStems(on root: SCNNode) {
        if root.childNode(withName: "htHOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleCurbMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleCurbMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOABees(on root: SCNNode) {
        if root.childNode(withName: "htHOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleCurbMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOADew(on root: SCNNode) {
        if root.childNode(withName: "htHOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleCurbMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleCurbMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleCurbMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOAStone(on root: SCNNode) {
        if root.childNode(withName: "htHOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleCurbMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOASoil(on root: SCNNode) {
        if root.childNode(withName: "htHOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleCurbMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOACloth(on root: SCNNode) {
        if root.childNode(withName: "htHOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleCurbMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOABase(on root: SCNNode) {
        if root.childNode(withName: "htHOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleCurbMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBridleCurbMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleCurbMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
