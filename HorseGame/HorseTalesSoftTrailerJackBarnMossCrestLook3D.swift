import SceneKit
import UIKit

/// Soft HT SoftTrailerJackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerJackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUTBlooms(on: root)
        addFUTStems(on: root)
        addFUTLeaves(on: root)
        addFUTBees(on: root)
        addFUTDew(on: root)
        addFUTGrass(on: root)
        addFUTButterfly(on: root)
        addFUTStone(on: root)
        addFUTSoil(on: root)
        addFUTCloth(on: root)
        addFUTBase(on: root)
        addFUTShadow(on: root)
        polishSoftTrailerJackBarnMossCrestMaterials(on: root)
    }

    private static func addFUTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerJackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUTStems(on root: SCNNode) {
        if root.childNode(withName: "htFUTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerJackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerJackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUTBees(on root: SCNNode) {
        if root.childNode(withName: "htFUTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerJackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUTDew(on root: SCNNode) {
        if root.childNode(withName: "htFUTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerJackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerJackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerJackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUTStone(on root: SCNNode) {
        if root.childNode(withName: "htFUTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerJackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerJackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerJackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUTBase(on root: SCNNode) {
        if root.childNode(withName: "htFUTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerJackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUTShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTrailerJackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerJackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
