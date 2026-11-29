import SceneKit
import UIKit

/// Soft HT SoftStarHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQPBlooms(on: root)
        addJQPStems(on: root)
        addJQPLeaves(on: root)
        addJQPBees(on: root)
        addJQPDew(on: root)
        addJQPGrass(on: root)
        addJQPButterfly(on: root)
        addJQPStone(on: root)
        addJQPSoil(on: root)
        addJQPCloth(on: root)
        addJQPBase(on: root)
        addJQPShadow(on: root)
        polishSoftStarHangerMossCrestMaterials(on: root)
    }

    private static func addJQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQPStems(on root: SCNNode) {
        if root.childNode(withName: "htJQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQPBees(on root: SCNNode) {
        if root.childNode(withName: "htJQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQPDew(on root: SCNNode) {
        if root.childNode(withName: "htJQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQPStone(on root: SCNNode) {
        if root.childNode(withName: "htJQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQPBase(on root: SCNNode) {
        if root.childNode(withName: "htJQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStarHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
