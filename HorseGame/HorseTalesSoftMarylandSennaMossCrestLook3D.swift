import SceneKit
import UIKit

/// Soft HT SoftMarylandSennaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarylandSennaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAZBlooms(on: root)
        addAAZStems(on: root)
        addAAZLeaves(on: root)
        addAAZBees(on: root)
        addAAZDew(on: root)
        addAAZGrass(on: root)
        addAAZButterfly(on: root)
        addAAZStone(on: root)
        addAAZSoil(on: root)
        addAAZCloth(on: root)
        addAAZBase(on: root)
        addAAZShadow(on: root)
        polishSoftMarylandSennaMossCrestMaterials(on: root)
    }

    private static func addAAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarylandSennaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAZStems(on root: SCNNode) {
        if root.childNode(withName: "htAAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarylandSennaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarylandSennaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAZBees(on root: SCNNode) {
        if root.childNode(withName: "htAAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarylandSennaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAZDew(on root: SCNNode) {
        if root.childNode(withName: "htAAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarylandSennaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarylandSennaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarylandSennaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAZStone(on root: SCNNode) {
        if root.childNode(withName: "htAAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarylandSennaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarylandSennaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarylandSennaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAZBase(on root: SCNNode) {
        if root.childNode(withName: "htAAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarylandSennaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAZShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMarylandSennaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarylandSennaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
