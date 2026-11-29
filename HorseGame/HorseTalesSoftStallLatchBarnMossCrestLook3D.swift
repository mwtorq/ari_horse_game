import SceneKit
import UIKit

/// Soft HT SoftStallLatchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallLatchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQSBlooms(on: root)
        addFQSStems(on: root)
        addFQSLeaves(on: root)
        addFQSBees(on: root)
        addFQSDew(on: root)
        addFQSGrass(on: root)
        addFQSButterfly(on: root)
        addFQSStone(on: root)
        addFQSSoil(on: root)
        addFQSCloth(on: root)
        addFQSBase(on: root)
        addFQSShadow(on: root)
        polishSoftStallLatchBarnMossCrestMaterials(on: root)
    }

    private static func addFQSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallLatchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQSStems(on root: SCNNode) {
        if root.childNode(withName: "htFQSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallLatchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallLatchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQSBees(on root: SCNNode) {
        if root.childNode(withName: "htFQSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallLatchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQSDew(on root: SCNNode) {
        if root.childNode(withName: "htFQSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallLatchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallLatchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallLatchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQSStone(on root: SCNNode) {
        if root.childNode(withName: "htFQSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallLatchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallLatchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallLatchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQSBase(on root: SCNNode) {
        if root.childNode(withName: "htFQSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallLatchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStallLatchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallLatchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
