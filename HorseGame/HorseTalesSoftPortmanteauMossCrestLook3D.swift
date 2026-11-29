import SceneKit
import UIKit

/// Soft HT SoftPortmanteauMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortmanteauMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYfqBlooms(on: root)
        addYfqStems(on: root)
        addYfqLeaves(on: root)
        addYfqBees(on: root)
        addYfqDew(on: root)
        addYfqGrass(on: root)
        addYfqButterfly(on: root)
        addYfqStone(on: root)
        addYfqSoil(on: root)
        addYfqCloth(on: root)
        addYfqBase(on: root)
        addYfqShadow(on: root)
        polishSoftPortmanteauMossCrestMaterials(on: root)
    }

    private static func addYfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortmanteauMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYfqStems(on root: SCNNode) {
        if root.childNode(withName: "htYfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortmanteauMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortmanteauMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYfqBees(on root: SCNNode) {
        if root.childNode(withName: "htYfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortmanteauMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYfqDew(on root: SCNNode) {
        if root.childNode(withName: "htYfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortmanteauMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htYfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortmanteauMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortmanteauMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYfqStone(on root: SCNNode) {
        if root.childNode(withName: "htYfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortmanteauMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htYfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortmanteauMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htYfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortmanteauMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYfqBase(on root: SCNNode) {
        if root.childNode(withName: "htYfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortmanteauMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htYfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYfqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPortmanteauMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortmanteauMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
