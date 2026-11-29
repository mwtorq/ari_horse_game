import SceneKit
import UIKit

/// Soft HT SoftPrickPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrickPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZJBlooms(on: root)
        addCZJStems(on: root)
        addCZJLeaves(on: root)
        addCZJBees(on: root)
        addCZJDew(on: root)
        addCZJGrass(on: root)
        addCZJButterfly(on: root)
        addCZJStone(on: root)
        addCZJSoil(on: root)
        addCZJCloth(on: root)
        addCZJBase(on: root)
        addCZJShadow(on: root)
        polishSoftPrickPunchMossCrestMaterials(on: root)
    }

    private static func addCZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrickPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZJStems(on root: SCNNode) {
        if root.childNode(withName: "htCZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrickPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrickPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZJBees(on root: SCNNode) {
        if root.childNode(withName: "htCZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrickPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZJDew(on root: SCNNode) {
        if root.childNode(withName: "htCZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrickPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrickPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrickPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZJStone(on root: SCNNode) {
        if root.childNode(withName: "htCZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrickPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrickPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrickPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZJBase(on root: SCNNode) {
        if root.childNode(withName: "htCZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrickPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrickPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrickPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
