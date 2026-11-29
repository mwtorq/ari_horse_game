import SceneKit
import UIKit

/// Soft HT SoftScarSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCITBlooms(on: root)
        addCITStems(on: root)
        addCITLeaves(on: root)
        addCITBees(on: root)
        addCITDew(on: root)
        addCITGrass(on: root)
        addCITButterfly(on: root)
        addCITStone(on: root)
        addCITSoil(on: root)
        addCITCloth(on: root)
        addCITBase(on: root)
        addCITShadow(on: root)
        polishSoftScarSprayMossCrestMaterials(on: root)
    }

    private static func addCITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCITStems(on root: SCNNode) {
        if root.childNode(withName: "htCITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCITBees(on root: SCNNode) {
        if root.childNode(withName: "htCITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCITDew(on root: SCNNode) {
        if root.childNode(withName: "htCITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCITGrass(on root: SCNNode) {
        if root.childNode(withName: "htCITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCITStone(on root: SCNNode) {
        if root.childNode(withName: "htCITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCITSoil(on root: SCNNode) {
        if root.childNode(withName: "htCITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCITCloth(on root: SCNNode) {
        if root.childNode(withName: "htCITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCITBase(on root: SCNNode) {
        if root.childNode(withName: "htCITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCITShadow(on root: SCNNode) {
        if root.childNode(withName: "htCITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCITShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
