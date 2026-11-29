import SceneKit
import UIKit

/// Soft HT SoftPolygonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPolygonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWaoBlooms(on: root)
        addWaoStems(on: root)
        addWaoLeaves(on: root)
        addWaoBees(on: root)
        addWaoDew(on: root)
        addWaoGrass(on: root)
        addWaoButterfly(on: root)
        addWaoStone(on: root)
        addWaoSoil(on: root)
        addWaoCloth(on: root)
        addWaoBase(on: root)
        addWaoShadow(on: root)
        polishSoftPolygonMossCrestMaterials(on: root)
    }

    private static func addWaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPolygonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaoStems(on root: SCNNode) {
        if root.childNode(withName: "htWaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPolygonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPolygonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWaoBees(on root: SCNNode) {
        if root.childNode(withName: "htWaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPolygonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaoDew(on root: SCNNode) {
        if root.childNode(withName: "htWaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPolygonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htWaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPolygonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPolygonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWaoStone(on root: SCNNode) {
        if root.childNode(withName: "htWaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPolygonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htWaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolygonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htWaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolygonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaoBase(on root: SCNNode) {
        if root.childNode(withName: "htWaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolygonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htWaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWaoShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPolygonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPolygonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
