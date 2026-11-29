import SceneKit
import UIKit

/// Soft HT SoftDiplomaRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNOBlooms(on: root)
        addJNOStems(on: root)
        addJNOLeaves(on: root)
        addJNOBees(on: root)
        addJNODew(on: root)
        addJNOGrass(on: root)
        addJNOButterfly(on: root)
        addJNOStone(on: root)
        addJNOSoil(on: root)
        addJNOCloth(on: root)
        addJNOBase(on: root)
        addJNOShadow(on: root)
        polishSoftDiplomaRedBarnMossCrestMaterials(on: root)
    }

    private static func addJNOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNOStems(on root: SCNNode) {
        if root.childNode(withName: "htJNOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNOBees(on root: SCNNode) {
        if root.childNode(withName: "htJNOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNODew(on root: SCNNode) {
        if root.childNode(withName: "htJNODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNOStone(on root: SCNNode) {
        if root.childNode(withName: "htJNOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNOBase(on root: SCNNode) {
        if root.childNode(withName: "htJNOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDiplomaRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
