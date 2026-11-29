import SceneKit
import UIKit

/// Soft HT SoftBinocularRestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBinocularRestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAkoBlooms(on: root)
        addAkoStems(on: root)
        addAkoLeaves(on: root)
        addAkoBees(on: root)
        addAkoDew(on: root)
        addAkoGrass(on: root)
        addAkoButterfly(on: root)
        addAkoStone(on: root)
        addAkoSoil(on: root)
        addAkoCloth(on: root)
        addAkoBase(on: root)
        addAkoShadow(on: root)
        polishSoftBinocularRestMossCrestMaterials(on: root)
    }

    private static func addAkoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAkoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBinocularRestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkoStems(on root: SCNNode) {
        if root.childNode(withName: "htAkoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBinocularRestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAkoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBinocularRestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAkoBees(on root: SCNNode) {
        if root.childNode(withName: "htAkoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBinocularRestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkoDew(on root: SCNNode) {
        if root.childNode(withName: "htAkoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBinocularRestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAkoGrass(on root: SCNNode) {
        if root.childNode(withName: "htAkoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBinocularRestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAkoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAkoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBinocularRestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkoStone(on root: SCNNode) {
        if root.childNode(withName: "htAkoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBinocularRestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkoSoil(on root: SCNNode) {
        if root.childNode(withName: "htAkoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBinocularRestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkoCloth(on root: SCNNode) {
        if root.childNode(withName: "htAkoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBinocularRestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkoBase(on root: SCNNode) {
        if root.childNode(withName: "htAkoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBinocularRestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkoShadow(on root: SCNNode) {
        if root.childNode(withName: "htAkoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkoShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBinocularRestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBinocularRestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
