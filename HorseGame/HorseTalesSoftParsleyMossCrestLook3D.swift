import SceneKit
import UIKit

/// Soft HT SoftParsleyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftParsleyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUelBlooms(on: root)
        addUelStems(on: root)
        addUelLeaves(on: root)
        addUelBees(on: root)
        addUelDew(on: root)
        addUelGrass(on: root)
        addUelButterfly(on: root)
        addUelStone(on: root)
        addUelSoil(on: root)
        addUelCloth(on: root)
        addUelBase(on: root)
        addUelShadow(on: root)
        polishSoftParsleyMossCrestMaterials(on: root)
    }

    private static func addUelBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUelBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softParsleyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUelStems(on root: SCNNode) {
        if root.childNode(withName: "htUelStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softParsleyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUelLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUelLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softParsleyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUelBees(on root: SCNNode) {
        if root.childNode(withName: "htUelBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softParsleyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUelDew(on root: SCNNode) {
        if root.childNode(withName: "htUelDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softParsleyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUelGrass(on root: SCNNode) {
        if root.childNode(withName: "htUelGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softParsleyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUelButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUelButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softParsleyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUelStone(on root: SCNNode) {
        if root.childNode(withName: "htUelStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softParsleyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUelSoil(on root: SCNNode) {
        if root.childNode(withName: "htUelSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParsleyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUelCloth(on root: SCNNode) {
        if root.childNode(withName: "htUelCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParsleyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUelBase(on root: SCNNode) {
        if root.childNode(withName: "htUelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParsleyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUelShadow(on root: SCNNode) {
        if root.childNode(withName: "htUelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUelShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softParsleyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftParsleyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
