import SceneKit
import UIKit

/// Soft HT SoftDiplomaLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJONBlooms(on: root)
        addJONStems(on: root)
        addJONLeaves(on: root)
        addJONBees(on: root)
        addJONDew(on: root)
        addJONGrass(on: root)
        addJONButterfly(on: root)
        addJONStone(on: root)
        addJONSoil(on: root)
        addJONCloth(on: root)
        addJONBase(on: root)
        addJONShadow(on: root)
        polishSoftDiplomaLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJONStems(on root: SCNNode) {
        if root.childNode(withName: "htJONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJONBees(on root: SCNNode) {
        if root.childNode(withName: "htJONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJONDew(on root: SCNNode) {
        if root.childNode(withName: "htJONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJONGrass(on root: SCNNode) {
        if root.childNode(withName: "htJONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJONStone(on root: SCNNode) {
        if root.childNode(withName: "htJONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJONSoil(on root: SCNNode) {
        if root.childNode(withName: "htJONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJONCloth(on root: SCNNode) {
        if root.childNode(withName: "htJONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJONBase(on root: SCNNode) {
        if root.childNode(withName: "htJONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJONShadow(on root: SCNNode) {
        if root.childNode(withName: "htJONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJONShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDiplomaLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
