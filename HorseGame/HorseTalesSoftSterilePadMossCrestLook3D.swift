import SceneKit
import UIKit

/// Soft HT SoftSterilePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSterilePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCILBlooms(on: root)
        addCILStems(on: root)
        addCILLeaves(on: root)
        addCILBees(on: root)
        addCILDew(on: root)
        addCILGrass(on: root)
        addCILButterfly(on: root)
        addCILStone(on: root)
        addCILSoil(on: root)
        addCILCloth(on: root)
        addCILBase(on: root)
        addCILShadow(on: root)
        polishSoftSterilePadMossCrestMaterials(on: root)
    }

    private static func addCILBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCILBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSterilePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCILStems(on root: SCNNode) {
        if root.childNode(withName: "htCILStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSterilePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCILLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCILLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSterilePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCILBees(on root: SCNNode) {
        if root.childNode(withName: "htCILBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSterilePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCILDew(on root: SCNNode) {
        if root.childNode(withName: "htCILDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSterilePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCILGrass(on root: SCNNode) {
        if root.childNode(withName: "htCILGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSterilePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCILButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCILButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSterilePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCILStone(on root: SCNNode) {
        if root.childNode(withName: "htCILStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSterilePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCILSoil(on root: SCNNode) {
        if root.childNode(withName: "htCILSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSterilePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCILCloth(on root: SCNNode) {
        if root.childNode(withName: "htCILCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSterilePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCILBase(on root: SCNNode) {
        if root.childNode(withName: "htCILBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSterilePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCILShadow(on root: SCNNode) {
        if root.childNode(withName: "htCILShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCILShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSterilePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSterilePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
