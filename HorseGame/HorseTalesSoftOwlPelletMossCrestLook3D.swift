import SceneKit
import UIKit

/// Soft HT SoftOwlPelletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOwlPelletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEwqBlooms(on: root)
        addEwqStems(on: root)
        addEwqLeaves(on: root)
        addEwqBees(on: root)
        addEwqDew(on: root)
        addEwqGrass(on: root)
        addEwqButterfly(on: root)
        addEwqStone(on: root)
        addEwqSoil(on: root)
        addEwqCloth(on: root)
        addEwqBase(on: root)
        addEwqShadow(on: root)
        polishSoftOwlPelletMossCrestMaterials(on: root)
    }

    private static func addEwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOwlPelletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwqStems(on root: SCNNode) {
        if root.childNode(withName: "htEwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOwlPelletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOwlPelletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEwqBees(on root: SCNNode) {
        if root.childNode(withName: "htEwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOwlPelletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwqDew(on root: SCNNode) {
        if root.childNode(withName: "htEwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOwlPelletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htEwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOwlPelletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOwlPelletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEwqStone(on root: SCNNode) {
        if root.childNode(withName: "htEwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOwlPelletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htEwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPelletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htEwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPelletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwqBase(on root: SCNNode) {
        if root.childNode(withName: "htEwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPelletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htEwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEwqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOwlPelletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOwlPelletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
