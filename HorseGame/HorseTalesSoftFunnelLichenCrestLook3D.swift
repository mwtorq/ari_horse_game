import SceneKit
import UIKit

/// Soft HT SoftFunnelLichenCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFunnelLichenCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFunBlooms(on: root)
        addFunStems(on: root)
        addFunLeaves(on: root)
        addFunBees(on: root)
        addFunDew(on: root)
        addFunGrass(on: root)
        addFunButterfly(on: root)
        addFunStone(on: root)
        addFunSoil(on: root)
        addFunCloth(on: root)
        addFunBase(on: root)
        addFunShadow(on: root)
        polishSoftFunnelLichenCrestMaterials(on: root)
    }

    private static func addFunBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFunBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFunnelLichenCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFunStems(on root: SCNNode) {
        if root.childNode(withName: "htFunStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFunnelLichenCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFunLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFunLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFunnelLichenCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFunBees(on root: SCNNode) {
        if root.childNode(withName: "htFunBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFunnelLichenCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFunDew(on root: SCNNode) {
        if root.childNode(withName: "htFunDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFunnelLichenCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFunGrass(on root: SCNNode) {
        if root.childNode(withName: "htFunGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFunnelLichenCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFunButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFunButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFunnelLichenCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFunStone(on root: SCNNode) {
        if root.childNode(withName: "htFunStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFunnelLichenCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFunSoil(on root: SCNNode) {
        if root.childNode(withName: "htFunSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFunnelLichenCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFunCloth(on root: SCNNode) {
        if root.childNode(withName: "htFunCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFunnelLichenCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFunBase(on root: SCNNode) {
        if root.childNode(withName: "htFunBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFunnelLichenCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFunShadow(on root: SCNNode) {
        if root.childNode(withName: "htFunShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFunShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFunnelLichenCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFunnelLichenCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
