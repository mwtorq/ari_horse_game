import SceneKit
import UIKit

/// Soft HT SoftChiltepinCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiltepinCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCtpBlooms(on: root)
        addCtpStems(on: root)
        addCtpLeaves(on: root)
        addCtpBees(on: root)
        addCtpDew(on: root)
        addCtpGrass(on: root)
        addCtpButterfly(on: root)
        addCtpStone(on: root)
        addCtpSoil(on: root)
        addCtpCloth(on: root)
        addCtpBase(on: root)
        addCtpShadow(on: root)
        polishSoftChiltepinCrestMaterials(on: root)
    }

    private static func addCtpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCtpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiltepinCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtpStems(on root: SCNNode) {
        if root.childNode(withName: "htCtpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiltepinCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCtpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiltepinCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCtpBees(on root: SCNNode) {
        if root.childNode(withName: "htCtpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiltepinCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtpDew(on root: SCNNode) {
        if root.childNode(withName: "htCtpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiltepinCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCtpGrass(on root: SCNNode) {
        if root.childNode(withName: "htCtpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiltepinCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCtpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCtpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiltepinCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCtpStone(on root: SCNNode) {
        if root.childNode(withName: "htCtpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiltepinCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCtpSoil(on root: SCNNode) {
        if root.childNode(withName: "htCtpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChiltepinCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtpCloth(on root: SCNNode) {
        if root.childNode(withName: "htCtpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChiltepinCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtpBase(on root: SCNNode) {
        if root.childNode(withName: "htCtpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChiltepinCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCtpShadow(on root: SCNNode) {
        if root.childNode(withName: "htCtpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCtpShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChiltepinCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiltepinCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
