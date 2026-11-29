import SceneKit
import UIKit

/// Soft HT SoftFlooringChiselMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlooringChiselMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDBTBlooms(on: root)
        addDBTStems(on: root)
        addDBTLeaves(on: root)
        addDBTBees(on: root)
        addDBTDew(on: root)
        addDBTGrass(on: root)
        addDBTButterfly(on: root)
        addDBTStone(on: root)
        addDBTSoil(on: root)
        addDBTCloth(on: root)
        addDBTBase(on: root)
        addDBTShadow(on: root)
        polishSoftFlooringChiselMossCrestMaterials(on: root)
    }

    private static func addDBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlooringChiselMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBTStems(on root: SCNNode) {
        if root.childNode(withName: "htDBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlooringChiselMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlooringChiselMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDBTBees(on root: SCNNode) {
        if root.childNode(withName: "htDBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlooringChiselMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBTDew(on root: SCNNode) {
        if root.childNode(withName: "htDBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlooringChiselMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlooringChiselMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlooringChiselMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDBTStone(on root: SCNNode) {
        if root.childNode(withName: "htDBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlooringChiselMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlooringChiselMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlooringChiselMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBTBase(on root: SCNNode) {
        if root.childNode(withName: "htDBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlooringChiselMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDBTShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFlooringChiselMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlooringChiselMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
