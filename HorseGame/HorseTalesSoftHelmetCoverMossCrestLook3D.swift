import SceneKit
import UIKit

/// Soft HT SoftHelmetCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICTBlooms(on: root)
        addICTStems(on: root)
        addICTLeaves(on: root)
        addICTBees(on: root)
        addICTDew(on: root)
        addICTGrass(on: root)
        addICTButterfly(on: root)
        addICTStone(on: root)
        addICTSoil(on: root)
        addICTCloth(on: root)
        addICTBase(on: root)
        addICTShadow(on: root)
        polishSoftHelmetCoverMossCrestMaterials(on: root)
    }

    private static func addICTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICTStems(on root: SCNNode) {
        if root.childNode(withName: "htICTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICTBees(on root: SCNNode) {
        if root.childNode(withName: "htICTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICTDew(on root: SCNNode) {
        if root.childNode(withName: "htICTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICTGrass(on root: SCNNode) {
        if root.childNode(withName: "htICTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICTStone(on root: SCNNode) {
        if root.childNode(withName: "htICTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICTSoil(on root: SCNNode) {
        if root.childNode(withName: "htICTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICTCloth(on root: SCNNode) {
        if root.childNode(withName: "htICTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICTBase(on root: SCNNode) {
        if root.childNode(withName: "htICTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICTShadow(on root: SCNNode) {
        if root.childNode(withName: "htICTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
