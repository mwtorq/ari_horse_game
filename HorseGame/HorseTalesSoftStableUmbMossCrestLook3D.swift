import SceneKit
import UIKit

/// Soft HT SoftStableUmbMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableUmbMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRTBlooms(on: root)
        addGRTStems(on: root)
        addGRTLeaves(on: root)
        addGRTBees(on: root)
        addGRTDew(on: root)
        addGRTGrass(on: root)
        addGRTButterfly(on: root)
        addGRTStone(on: root)
        addGRTSoil(on: root)
        addGRTCloth(on: root)
        addGRTBase(on: root)
        addGRTShadow(on: root)
        polishSoftStableUmbMossCrestMaterials(on: root)
    }

    private static func addGRTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableUmbMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRTStems(on root: SCNNode) {
        if root.childNode(withName: "htGRTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableUmbMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableUmbMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRTBees(on root: SCNNode) {
        if root.childNode(withName: "htGRTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableUmbMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRTDew(on root: SCNNode) {
        if root.childNode(withName: "htGRTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableUmbMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRTGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableUmbMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableUmbMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRTStone(on root: SCNNode) {
        if root.childNode(withName: "htGRTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableUmbMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRTSoil(on root: SCNNode) {
        if root.childNode(withName: "htGRTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableUmbMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRTCloth(on root: SCNNode) {
        if root.childNode(withName: "htGRTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableUmbMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRTBase(on root: SCNNode) {
        if root.childNode(withName: "htGRTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableUmbMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRTShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableUmbMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableUmbMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
