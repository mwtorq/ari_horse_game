import SceneKit
import UIKit

/// Soft HT SoftNoseTwitchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNoseTwitchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEOBlooms(on: root)
        addGEOStems(on: root)
        addGEOLeaves(on: root)
        addGEOBees(on: root)
        addGEODew(on: root)
        addGEOGrass(on: root)
        addGEOButterfly(on: root)
        addGEOStone(on: root)
        addGEOSoil(on: root)
        addGEOCloth(on: root)
        addGEOBase(on: root)
        addGEOShadow(on: root)
        polishSoftNoseTwitchBarnMossCrestMaterials(on: root)
    }

    private static func addGEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softNoseTwitchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEOStems(on root: SCNNode) {
        if root.childNode(withName: "htGEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softNoseTwitchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softNoseTwitchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEOBees(on root: SCNNode) {
        if root.childNode(withName: "htGEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softNoseTwitchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEODew(on root: SCNNode) {
        if root.childNode(withName: "htGEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softNoseTwitchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softNoseTwitchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softNoseTwitchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEOStone(on root: SCNNode) {
        if root.childNode(withName: "htGEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softNoseTwitchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoseTwitchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoseTwitchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEOBase(on root: SCNNode) {
        if root.childNode(withName: "htGEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoseTwitchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softNoseTwitchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNoseTwitchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
