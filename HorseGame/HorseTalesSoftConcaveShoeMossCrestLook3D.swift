import SceneKit
import UIKit

/// Soft HT SoftConcaveShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftConcaveShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGSBlooms(on: root)
        addCGSStems(on: root)
        addCGSLeaves(on: root)
        addCGSBees(on: root)
        addCGSDew(on: root)
        addCGSGrass(on: root)
        addCGSButterfly(on: root)
        addCGSStone(on: root)
        addCGSSoil(on: root)
        addCGSCloth(on: root)
        addCGSBase(on: root)
        addCGSShadow(on: root)
        polishSoftConcaveShoeMossCrestMaterials(on: root)
    }

    private static func addCGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softConcaveShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGSStems(on root: SCNNode) {
        if root.childNode(withName: "htCGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softConcaveShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softConcaveShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGSBees(on root: SCNNode) {
        if root.childNode(withName: "htCGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softConcaveShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGSDew(on root: SCNNode) {
        if root.childNode(withName: "htCGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softConcaveShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softConcaveShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softConcaveShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGSStone(on root: SCNNode) {
        if root.childNode(withName: "htCGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softConcaveShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConcaveShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConcaveShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGSBase(on root: SCNNode) {
        if root.childNode(withName: "htCGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConcaveShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softConcaveShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftConcaveShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
