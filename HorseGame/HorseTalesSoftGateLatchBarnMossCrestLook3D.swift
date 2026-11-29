import SceneKit
import UIKit

/// Soft HT SoftGateLatchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateLatchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXTBlooms(on: root)
        addFXTStems(on: root)
        addFXTLeaves(on: root)
        addFXTBees(on: root)
        addFXTDew(on: root)
        addFXTGrass(on: root)
        addFXTButterfly(on: root)
        addFXTStone(on: root)
        addFXTSoil(on: root)
        addFXTCloth(on: root)
        addFXTBase(on: root)
        addFXTShadow(on: root)
        polishSoftGateLatchBarnMossCrestMaterials(on: root)
    }

    private static func addFXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateLatchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXTStems(on root: SCNNode) {
        if root.childNode(withName: "htFXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateLatchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateLatchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXTBees(on root: SCNNode) {
        if root.childNode(withName: "htFXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateLatchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXTDew(on root: SCNNode) {
        if root.childNode(withName: "htFXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateLatchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateLatchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateLatchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXTStone(on root: SCNNode) {
        if root.childNode(withName: "htFXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateLatchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGateLatchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGateLatchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXTBase(on root: SCNNode) {
        if root.childNode(withName: "htFXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGateLatchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGateLatchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateLatchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
