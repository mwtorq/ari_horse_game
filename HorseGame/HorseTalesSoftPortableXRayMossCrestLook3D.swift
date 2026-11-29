import SceneKit
import UIKit

/// Soft HT SoftPortableXRayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortableXRayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGTBlooms(on: root)
        addGGTStems(on: root)
        addGGTLeaves(on: root)
        addGGTBees(on: root)
        addGGTDew(on: root)
        addGGTGrass(on: root)
        addGGTButterfly(on: root)
        addGGTStone(on: root)
        addGGTSoil(on: root)
        addGGTCloth(on: root)
        addGGTBase(on: root)
        addGGTShadow(on: root)
        polishSoftPortableXRayMossCrestMaterials(on: root)
    }

    private static func addGGTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortableXRayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGTStems(on root: SCNNode) {
        if root.childNode(withName: "htGGTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortableXRayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortableXRayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGTBees(on root: SCNNode) {
        if root.childNode(withName: "htGGTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortableXRayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGTDew(on root: SCNNode) {
        if root.childNode(withName: "htGGTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortableXRayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortableXRayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortableXRayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGTStone(on root: SCNNode) {
        if root.childNode(withName: "htGGTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortableXRayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPortableXRayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPortableXRayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGTBase(on root: SCNNode) {
        if root.childNode(withName: "htGGTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPortableXRayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPortableXRayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortableXRayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
