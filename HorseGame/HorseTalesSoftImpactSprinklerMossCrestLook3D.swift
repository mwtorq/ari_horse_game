import SceneKit
import UIKit

/// Soft HT SoftImpactSprinklerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftImpactSprinklerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNRBlooms(on: root)
        addDNRStems(on: root)
        addDNRLeaves(on: root)
        addDNRBees(on: root)
        addDNRDew(on: root)
        addDNRGrass(on: root)
        addDNRButterfly(on: root)
        addDNRStone(on: root)
        addDNRSoil(on: root)
        addDNRCloth(on: root)
        addDNRBase(on: root)
        addDNRShadow(on: root)
        polishSoftImpactSprinklerMossCrestMaterials(on: root)
    }

    private static func addDNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softImpactSprinklerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNRStems(on root: SCNNode) {
        if root.childNode(withName: "htDNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softImpactSprinklerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softImpactSprinklerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNRBees(on root: SCNNode) {
        if root.childNode(withName: "htDNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softImpactSprinklerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNRDew(on root: SCNNode) {
        if root.childNode(withName: "htDNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softImpactSprinklerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softImpactSprinklerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softImpactSprinklerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNRStone(on root: SCNNode) {
        if root.childNode(withName: "htDNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softImpactSprinklerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSprinklerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSprinklerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNRBase(on root: SCNNode) {
        if root.childNode(withName: "htDNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSprinklerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSprinklerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftImpactSprinklerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
