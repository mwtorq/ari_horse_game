import SceneKit
import UIKit

/// Soft HT SoftTrailSportBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailSportBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCTBlooms(on: root)
        addFCTStems(on: root)
        addFCTLeaves(on: root)
        addFCTBees(on: root)
        addFCTDew(on: root)
        addFCTGrass(on: root)
        addFCTButterfly(on: root)
        addFCTStone(on: root)
        addFCTSoil(on: root)
        addFCTCloth(on: root)
        addFCTBase(on: root)
        addFCTShadow(on: root)
        polishSoftTrailSportBootMossCrestMaterials(on: root)
    }

    private static func addFCTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailSportBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCTStems(on root: SCNNode) {
        if root.childNode(withName: "htFCTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailSportBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailSportBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCTBees(on root: SCNNode) {
        if root.childNode(withName: "htFCTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailSportBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCTDew(on root: SCNNode) {
        if root.childNode(withName: "htFCTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailSportBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailSportBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailSportBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCTStone(on root: SCNNode) {
        if root.childNode(withName: "htFCTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailSportBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailSportBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailSportBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCTBase(on root: SCNNode) {
        if root.childNode(withName: "htFCTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailSportBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTrailSportBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailSportBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
