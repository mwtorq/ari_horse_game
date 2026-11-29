import SceneKit
import UIKit

/// Soft HT SoftStallChainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallChainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQTBlooms(on: root)
        addFQTStems(on: root)
        addFQTLeaves(on: root)
        addFQTBees(on: root)
        addFQTDew(on: root)
        addFQTGrass(on: root)
        addFQTButterfly(on: root)
        addFQTStone(on: root)
        addFQTSoil(on: root)
        addFQTCloth(on: root)
        addFQTBase(on: root)
        addFQTShadow(on: root)
        polishSoftStallChainBarnMossCrestMaterials(on: root)
    }

    private static func addFQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallChainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQTStems(on root: SCNNode) {
        if root.childNode(withName: "htFQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallChainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallChainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQTBees(on root: SCNNode) {
        if root.childNode(withName: "htFQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallChainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQTDew(on root: SCNNode) {
        if root.childNode(withName: "htFQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallChainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallChainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallChainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQTStone(on root: SCNNode) {
        if root.childNode(withName: "htFQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallChainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallChainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallChainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQTBase(on root: SCNNode) {
        if root.childNode(withName: "htFQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallChainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStallChainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallChainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
