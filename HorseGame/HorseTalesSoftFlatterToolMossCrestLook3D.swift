import SceneKit
import UIKit

/// Soft HT SoftFlatterToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlatterToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCERBlooms(on: root)
        addCERStems(on: root)
        addCERLeaves(on: root)
        addCERBees(on: root)
        addCERDew(on: root)
        addCERGrass(on: root)
        addCERButterfly(on: root)
        addCERStone(on: root)
        addCERSoil(on: root)
        addCERCloth(on: root)
        addCERBase(on: root)
        addCERShadow(on: root)
        polishSoftFlatterToolMossCrestMaterials(on: root)
    }

    private static func addCERBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCERBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlatterToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCERStems(on root: SCNNode) {
        if root.childNode(withName: "htCERStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlatterToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCERLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCERLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlatterToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCERBees(on root: SCNNode) {
        if root.childNode(withName: "htCERBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlatterToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCERDew(on root: SCNNode) {
        if root.childNode(withName: "htCERDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlatterToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCERGrass(on root: SCNNode) {
        if root.childNode(withName: "htCERGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlatterToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCERButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCERButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlatterToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCERStone(on root: SCNNode) {
        if root.childNode(withName: "htCERStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlatterToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCERSoil(on root: SCNNode) {
        if root.childNode(withName: "htCERSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlatterToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCERCloth(on root: SCNNode) {
        if root.childNode(withName: "htCERCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlatterToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCERBase(on root: SCNNode) {
        if root.childNode(withName: "htCERBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlatterToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCERShadow(on root: SCNNode) {
        if root.childNode(withName: "htCERShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCERShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlatterToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlatterToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
