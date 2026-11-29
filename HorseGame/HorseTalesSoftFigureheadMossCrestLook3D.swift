import SceneKit
import UIKit

/// Soft HT SoftFigureheadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFigureheadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOtqBlooms(on: root)
        addOtqStems(on: root)
        addOtqLeaves(on: root)
        addOtqBees(on: root)
        addOtqDew(on: root)
        addOtqGrass(on: root)
        addOtqButterfly(on: root)
        addOtqStone(on: root)
        addOtqSoil(on: root)
        addOtqCloth(on: root)
        addOtqBase(on: root)
        addOtqShadow(on: root)
        polishSoftFigureheadMossCrestMaterials(on: root)
    }

    private static func addOtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFigureheadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtqStems(on root: SCNNode) {
        if root.childNode(withName: "htOtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFigureheadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFigureheadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOtqBees(on root: SCNNode) {
        if root.childNode(withName: "htOtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFigureheadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtqDew(on root: SCNNode) {
        if root.childNode(withName: "htOtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFigureheadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htOtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFigureheadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFigureheadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOtqStone(on root: SCNNode) {
        if root.childNode(withName: "htOtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFigureheadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htOtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureheadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htOtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureheadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtqBase(on root: SCNNode) {
        if root.childNode(withName: "htOtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureheadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htOtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOtqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFigureheadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFigureheadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
