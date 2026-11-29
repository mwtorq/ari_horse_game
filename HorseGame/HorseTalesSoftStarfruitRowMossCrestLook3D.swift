import SceneKit
import UIKit

/// Soft HT SoftStarfruitRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarfruitRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMTBlooms(on: root)
        addAMTStems(on: root)
        addAMTLeaves(on: root)
        addAMTBees(on: root)
        addAMTDew(on: root)
        addAMTGrass(on: root)
        addAMTButterfly(on: root)
        addAMTStone(on: root)
        addAMTSoil(on: root)
        addAMTCloth(on: root)
        addAMTBase(on: root)
        addAMTShadow(on: root)
        polishSoftStarfruitRowMossCrestMaterials(on: root)
    }

    private static func addAMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarfruitRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMTStems(on root: SCNNode) {
        if root.childNode(withName: "htAMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarfruitRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarfruitRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMTBees(on root: SCNNode) {
        if root.childNode(withName: "htAMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarfruitRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMTDew(on root: SCNNode) {
        if root.childNode(withName: "htAMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarfruitRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarfruitRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarfruitRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMTStone(on root: SCNNode) {
        if root.childNode(withName: "htAMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarfruitRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarfruitRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarfruitRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMTBase(on root: SCNNode) {
        if root.childNode(withName: "htAMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarfruitRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStarfruitRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarfruitRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
