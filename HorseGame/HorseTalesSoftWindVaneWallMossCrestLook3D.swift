import SceneKit
import UIKit

/// Soft HT SoftWindVaneWallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindVaneWallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBTBlooms(on: root)
        addEBTStems(on: root)
        addEBTLeaves(on: root)
        addEBTBees(on: root)
        addEBTDew(on: root)
        addEBTGrass(on: root)
        addEBTButterfly(on: root)
        addEBTStone(on: root)
        addEBTSoil(on: root)
        addEBTCloth(on: root)
        addEBTBase(on: root)
        addEBTShadow(on: root)
        polishSoftWindVaneWallMossCrestMaterials(on: root)
    }

    private static func addEBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindVaneWallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBTStems(on root: SCNNode) {
        if root.childNode(withName: "htEBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindVaneWallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindVaneWallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBTBees(on root: SCNNode) {
        if root.childNode(withName: "htEBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindVaneWallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBTDew(on root: SCNNode) {
        if root.childNode(withName: "htEBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindVaneWallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindVaneWallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindVaneWallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBTStone(on root: SCNNode) {
        if root.childNode(withName: "htEBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindVaneWallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindVaneWallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindVaneWallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBTBase(on root: SCNNode) {
        if root.childNode(withName: "htEBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindVaneWallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindVaneWallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindVaneWallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
