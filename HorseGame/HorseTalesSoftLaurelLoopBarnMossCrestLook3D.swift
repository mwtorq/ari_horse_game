import SceneKit
import UIKit

/// Soft HT SoftLaurelLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJERBlooms(on: root)
        addJERStems(on: root)
        addJERLeaves(on: root)
        addJERBees(on: root)
        addJERDew(on: root)
        addJERGrass(on: root)
        addJERButterfly(on: root)
        addJERStone(on: root)
        addJERSoil(on: root)
        addJERCloth(on: root)
        addJERBase(on: root)
        addJERShadow(on: root)
        polishSoftLaurelLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJERStems(on root: SCNNode) {
        if root.childNode(withName: "htJERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJERBees(on root: SCNNode) {
        if root.childNode(withName: "htJERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJERDew(on root: SCNNode) {
        if root.childNode(withName: "htJERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJERGrass(on root: SCNNode) {
        if root.childNode(withName: "htJERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJERStone(on root: SCNNode) {
        if root.childNode(withName: "htJERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJERSoil(on root: SCNNode) {
        if root.childNode(withName: "htJERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJERCloth(on root: SCNNode) {
        if root.childNode(withName: "htJERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJERBase(on root: SCNNode) {
        if root.childNode(withName: "htJERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJERShadow(on root: SCNNode) {
        if root.childNode(withName: "htJERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJERShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLaurelLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
