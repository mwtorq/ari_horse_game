import SceneKit
import UIKit

/// Soft HT MapleSeedWhirl accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMapleSeedWhirlLook3D {

    static func applyAll(on root: SCNNode) {
        addMapBlooms(on: root)
        addMapStems(on: root)
        addMapLeaves(on: root)
        addMapBees(on: root)
        addMapDew(on: root)
        addMapGrass(on: root)
        addMapButterfly(on: root)
        addMapStone(on: root)
        addMapSoil(on: root)
        addMapCloth(on: root)
        addMapBase(on: root)
        addMapShadow(on: root)
        polishMapleSeedWhirlMaterials(on: root)
    }

    private static func addMapBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMapBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.mapleSeedWhirlBloom(index: i)
            b.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.2, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMapStems(on root: SCNNode) {
        if root.childNode(withName: "htMapStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let s = GeometryKit3D.mapleSeedWhirlStem(index: i)
            s.position = SCNVector3(p.x + -0.7 + Float(i % 4) * 0.12, 0.1, p.z + 0.4 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMapLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMapLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.mapleSeedWhirlLeaf(index: i)
            l.position = SCNVector3(p.x + -0.75 + Float(i) * 0.12, 0.08, p.z + 0.35000000000000003)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMapBees(on root: SCNNode) {
        if root.childNode(withName: "htMapBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.mapleSeedWhirlBee(index: i)
            b.position = SCNVector3(p.x + -0.6 + Float(i) * 0.12, 0.32, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMapDew(on root: SCNNode) {
        if root.childNode(withName: "htMapDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.mapleSeedWhirlDew(index: i)
            d.position = SCNVector3(p.x + -0.6499999999999999 + Float(i) * 0.08, 0.18000000000000002, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMapGrass(on root: SCNNode) {
        if root.childNode(withName: "htMapGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.mapleSeedWhirlGrass(index: i)
            g.position = SCNVector3(p.x + -0.7999999999999999 + Float(i) * 0.1, 0.1, p.z + 0.30000000000000004)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMapButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMapButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.mapleSeedWhirlButterfly(index: i)
            b.position = SCNVector3(p.x + -0.5499999999999999 + Float(i) * 0.2, 0.38, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMapStone(on root: SCNNode) {
        if root.childNode(withName: "htMapStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let s = GeometryKit3D.mapleSeedWhirlStone(index: i)
            s.position = SCNVector3(p.x + -0.85 + Float(i) * 0.18, 0.05, p.z + 0.55)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addMapSoil(on root: SCNNode) {
        if root.childNode(withName: "htMapSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapSoil"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.mapleSeedWhirlSoil()
        s.position = SCNVector3(p.x + -0.5499999999999999, 0.03, p.z + 0.45)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addMapCloth(on root: SCNNode) {
        if root.childNode(withName: "htMapCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.mapleSeedWhirlCloth()
        c.position = SCNVector3(p.x + -0.5499999999999999, 0.04, p.z + 0.45)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMapBase(on root: SCNNode) {
        if root.childNode(withName: "htMapBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.mapleSeedWhirlBase()
        b.position = SCNVector3(p.x + -0.5499999999999999, 0.01, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMapShadow(on root: SCNNode) {
        if root.childNode(withName: "htMapShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMapShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.mapleSeedWhirlShadow()
        sh.position = SCNVector3(p.x + -0.5499999999999999, 0.005, p.z + 0.45)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMapleSeedWhirlMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
