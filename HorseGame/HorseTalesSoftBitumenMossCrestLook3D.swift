import SceneKit
import UIKit

/// Soft HT SoftBitumenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitumenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXguBlooms(on: root)
        addXguStems(on: root)
        addXguLeaves(on: root)
        addXguBees(on: root)
        addXguDew(on: root)
        addXguGrass(on: root)
        addXguButterfly(on: root)
        addXguStone(on: root)
        addXguSoil(on: root)
        addXguCloth(on: root)
        addXguBase(on: root)
        addXguShadow(on: root)
        polishSoftBitumenMossCrestMaterials(on: root)
    }

    private static func addXguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitumenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXguStems(on root: SCNNode) {
        if root.childNode(withName: "htXguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitumenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitumenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXguBees(on root: SCNNode) {
        if root.childNode(withName: "htXguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitumenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXguDew(on root: SCNNode) {
        if root.childNode(withName: "htXguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitumenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXguGrass(on root: SCNNode) {
        if root.childNode(withName: "htXguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitumenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitumenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXguStone(on root: SCNNode) {
        if root.childNode(withName: "htXguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitumenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXguSoil(on root: SCNNode) {
        if root.childNode(withName: "htXguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitumenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXguCloth(on root: SCNNode) {
        if root.childNode(withName: "htXguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitumenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXguBase(on root: SCNNode) {
        if root.childNode(withName: "htXguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitumenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXguShadow(on root: SCNNode) {
        if root.childNode(withName: "htXguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXguShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitumenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitumenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
