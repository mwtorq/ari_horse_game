import SceneKit
import UIKit

/// Soft HT SoftFlyFringeBrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlyFringeBrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGPBlooms(on: root)
        addFGPStems(on: root)
        addFGPLeaves(on: root)
        addFGPBees(on: root)
        addFGPDew(on: root)
        addFGPGrass(on: root)
        addFGPButterfly(on: root)
        addFGPStone(on: root)
        addFGPSoil(on: root)
        addFGPCloth(on: root)
        addFGPBase(on: root)
        addFGPShadow(on: root)
        polishSoftFlyFringeBrowMossCrestMaterials(on: root)
    }

    private static func addFGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlyFringeBrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGPStems(on root: SCNNode) {
        if root.childNode(withName: "htFGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlyFringeBrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlyFringeBrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGPBees(on root: SCNNode) {
        if root.childNode(withName: "htFGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlyFringeBrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGPDew(on root: SCNNode) {
        if root.childNode(withName: "htFGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlyFringeBrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlyFringeBrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlyFringeBrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGPStone(on root: SCNNode) {
        if root.childNode(withName: "htFGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlyFringeBrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlyFringeBrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlyFringeBrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGPBase(on root: SCNNode) {
        if root.childNode(withName: "htFGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlyFringeBrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFlyFringeBrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlyFringeBrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
