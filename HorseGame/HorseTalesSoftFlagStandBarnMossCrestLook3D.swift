import SceneKit
import UIKit

/// Soft HT SoftFlagStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXJBlooms(on: root)
        addIXJStems(on: root)
        addIXJLeaves(on: root)
        addIXJBees(on: root)
        addIXJDew(on: root)
        addIXJGrass(on: root)
        addIXJButterfly(on: root)
        addIXJStone(on: root)
        addIXJSoil(on: root)
        addIXJCloth(on: root)
        addIXJBase(on: root)
        addIXJShadow(on: root)
        polishSoftFlagStandBarnMossCrestMaterials(on: root)
    }

    private static func addIXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXJStems(on root: SCNNode) {
        if root.childNode(withName: "htIXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXJBees(on root: SCNNode) {
        if root.childNode(withName: "htIXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXJDew(on root: SCNNode) {
        if root.childNode(withName: "htIXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXJStone(on root: SCNNode) {
        if root.childNode(withName: "htIXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXJBase(on root: SCNNode) {
        if root.childNode(withName: "htIXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlagStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
