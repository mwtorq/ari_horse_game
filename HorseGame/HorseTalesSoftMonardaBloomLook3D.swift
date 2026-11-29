import SceneKit
import UIKit

/// Soft HT SoftMonardaBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMonardaBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMdbBlooms(on: root)
        addMdbStems(on: root)
        addMdbLeaves(on: root)
        addMdbBees(on: root)
        addMdbDew(on: root)
        addMdbGrass(on: root)
        addMdbButterfly(on: root)
        addMdbStone(on: root)
        addMdbSoil(on: root)
        addMdbCloth(on: root)
        addMdbBase(on: root)
        addMdbShadow(on: root)
        polishSoftMonardaBloomMaterials(on: root)
    }

    private static func addMdbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMdbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMonardaBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdbStems(on root: SCNNode) {
        if root.childNode(withName: "htMdbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMonardaBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.60 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMdbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMonardaBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.55)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMdbBees(on root: SCNNode) {
        if root.childNode(withName: "htMdbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMonardaBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.70)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdbDew(on root: SCNNode) {
        if root.childNode(withName: "htMdbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMonardaBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.65)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMdbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMdbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMonardaBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.50)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMdbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMdbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMonardaBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.75)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMdbStone(on root: SCNNode) {
        if root.childNode(withName: "htMdbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMonardaBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.75)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMdbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMdbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMdbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdbBase(on root: SCNNode) {
        if root.childNode(withName: "htMdbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMdbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMdbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMdbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMonardaBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.65)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMonardaBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
