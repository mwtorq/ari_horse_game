import SceneKit
import UIKit

/// Soft HT SoftFirepitGlowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirepitGlowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLhuBlooms(on: root)
        addLhuStems(on: root)
        addLhuLeaves(on: root)
        addLhuBees(on: root)
        addLhuDew(on: root)
        addLhuGrass(on: root)
        addLhuButterfly(on: root)
        addLhuStone(on: root)
        addLhuSoil(on: root)
        addLhuCloth(on: root)
        addLhuBase(on: root)
        addLhuShadow(on: root)
        polishSoftFirepitGlowMossCrestMaterials(on: root)
    }

    private static func addLhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirepitGlowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhuStems(on root: SCNNode) {
        if root.childNode(withName: "htLhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirepitGlowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirepitGlowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLhuBees(on root: SCNNode) {
        if root.childNode(withName: "htLhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirepitGlowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhuDew(on root: SCNNode) {
        if root.childNode(withName: "htLhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirepitGlowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htLhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirepitGlowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirepitGlowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLhuStone(on root: SCNNode) {
        if root.childNode(withName: "htLhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirepitGlowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htLhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirepitGlowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htLhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirepitGlowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhuBase(on root: SCNNode) {
        if root.childNode(withName: "htLhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirepitGlowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htLhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLhuShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFirepitGlowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirepitGlowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
