import SceneKit
import UIKit

/// Soft HT SoftStarWasherMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarWasherMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPSBlooms(on: root)
        addCPSStems(on: root)
        addCPSLeaves(on: root)
        addCPSBees(on: root)
        addCPSDew(on: root)
        addCPSGrass(on: root)
        addCPSButterfly(on: root)
        addCPSStone(on: root)
        addCPSSoil(on: root)
        addCPSCloth(on: root)
        addCPSBase(on: root)
        addCPSShadow(on: root)
        polishSoftStarWasherMossCrestMaterials(on: root)
    }

    private static func addCPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarWasherMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPSStems(on root: SCNNode) {
        if root.childNode(withName: "htCPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarWasherMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarWasherMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPSBees(on root: SCNNode) {
        if root.childNode(withName: "htCPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarWasherMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPSDew(on root: SCNNode) {
        if root.childNode(withName: "htCPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarWasherMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarWasherMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarWasherMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPSStone(on root: SCNNode) {
        if root.childNode(withName: "htCPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarWasherMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarWasherMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarWasherMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPSBase(on root: SCNNode) {
        if root.childNode(withName: "htCPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarWasherMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStarWasherMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarWasherMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
