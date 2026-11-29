import SceneKit
import UIKit

/// Soft HT SoftDiplomaClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiplomaClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOCBlooms(on: root)
        addJOCStems(on: root)
        addJOCLeaves(on: root)
        addJOCBees(on: root)
        addJOCDew(on: root)
        addJOCGrass(on: root)
        addJOCButterfly(on: root)
        addJOCStone(on: root)
        addJOCSoil(on: root)
        addJOCCloth(on: root)
        addJOCBase(on: root)
        addJOCShadow(on: root)
        polishSoftDiplomaClockBarnMossCrestMaterials(on: root)
    }

    private static func addJOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiplomaClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOCStems(on root: SCNNode) {
        if root.childNode(withName: "htJOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiplomaClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiplomaClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOCBees(on root: SCNNode) {
        if root.childNode(withName: "htJOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiplomaClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOCDew(on root: SCNNode) {
        if root.childNode(withName: "htJOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiplomaClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiplomaClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiplomaClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOCStone(on root: SCNNode) {
        if root.childNode(withName: "htJOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiplomaClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOCBase(on root: SCNNode) {
        if root.childNode(withName: "htJOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDiplomaClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiplomaClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
