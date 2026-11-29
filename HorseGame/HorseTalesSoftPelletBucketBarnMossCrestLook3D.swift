import SceneKit
import UIKit

/// Soft HT SoftPelletBucketBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelletBucketBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPSBlooms(on: root)
        addFPSStems(on: root)
        addFPSLeaves(on: root)
        addFPSBees(on: root)
        addFPSDew(on: root)
        addFPSGrass(on: root)
        addFPSButterfly(on: root)
        addFPSStone(on: root)
        addFPSSoil(on: root)
        addFPSCloth(on: root)
        addFPSBase(on: root)
        addFPSShadow(on: root)
        polishSoftPelletBucketBarnMossCrestMaterials(on: root)
    }

    private static func addFPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelletBucketBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPSStems(on root: SCNNode) {
        if root.childNode(withName: "htFPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelletBucketBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelletBucketBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPSBees(on root: SCNNode) {
        if root.childNode(withName: "htFPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelletBucketBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPSDew(on root: SCNNode) {
        if root.childNode(withName: "htFPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelletBucketBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelletBucketBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelletBucketBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPSStone(on root: SCNNode) {
        if root.childNode(withName: "htFPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelletBucketBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPelletBucketBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPelletBucketBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPSBase(on root: SCNNode) {
        if root.childNode(withName: "htFPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPelletBucketBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPelletBucketBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelletBucketBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
